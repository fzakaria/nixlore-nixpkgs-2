From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karate: init at 1.2.0
Date: Mon, 16 May 2022 07:04:47 +0000
Message-ID: <158007.r973483847@nixpkgs.nixlore.dev>
In-Reply-To: <158007@nixpkgs.nixlore.dev>
References: <158007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158007#pullrequestreview-973483847
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your contribution.

I'm not very familiar with packaging jar's but I found a package called tessera that pretty much does the same packaging method

There were a couple big changes I was suggesting and the output looked very hard to read so I've just got the whole change below (with some review explanation comments you should delete after):

(also please update this and your commit/pr message to init at `1.2.0` since there's been a new release)
```nix
# based on tessera package
{ lib, stdenvNoCC, fetchurl, jre, makeWrapper }:

# stdenvNoCC because you're not compiling anything
stdenvNoCC.mkDerivation rec {
  pname = "karate";
  version = "1.1.0";

  src = fetchurl {
    url = "https://github.com/karatelabs/karate/releases/download/v${version}/karate-${version}.jar";
    sha256 = "0pcm9dlps8s6k8pypm1ghhq3yjvivq60d8s2nk8hx0yrx2chdsa0";
  };
  dontUnpack = true;

  nativeBuildInputs = [ makeWrapper ];

  # just use within-build tools like makeWrapper
  # also since we're overwriting the installPhase we need to run the pre and post hooks
  installPhase = ''
    runHook preInstall
    makeWrapper ${jre}/bin/java $out/bin/karate --add-flags "-jar $src"
    runHook postInstall
  '';

  meta = with lib; {
    description = "API Test Automation Made Simple";
    # align longDescription like other packages
    longDescription = ''
      Karate is the only open-source tool to combine API test-automation, mocks,
      performance-testing and even UI automation into a single, unified
      framework. The BDD syntax popularized by Cucumber is language-neutral, and
      easy for even non-programmers. Assertions and HTML reports are built-in,
      and you can run tests in parallel for speed.
    '';
    homepage = "https://github.com/karatelabs/karate";
    changelog = "https://github.com/karatelabs/karate/releases/tag/v${version}";
    license = licenses.mit;
    maintainers = [ maintainers.kephasp ];
    # set platform based on the main dependency
    platforms = jre.meta.platforms;
  };
}
```
Output
```
λ ./result/bin/karate --help
07:57:33.456 [main]  INFO  com.intuit.karate - Karate version: 1.1.0
Usage: <main class> [-CDhsSW] [-d[=<debugPort>]] [-c=<cert>] [-e=<env>]
                    [-g=<configDir>] [-i=<importFile>] [-j=<jobServerUrl>]
                    [-k=<key>] [-n=<name>] [-o=<output>] [-p=<port>]
                    [-P=<prefix>] [-T=<threads>] [-w=<workingDir>] [-f=<formats>
                    [,<formats>...]]... [-H=<hookFactoryClassNames>[,
                    <hookFactoryClassNames>...]]... [-m=<mocks>[,
                    <mocks>...]]... [-t=<tags>]... [<paths>[$<paths>...]...]
      [<paths>[$<paths>...]...]
                            one or more tests (features) or search-paths to run
  -c, --cert=<cert>         ssl certificate (default: cert.pem)
  -C, --clean               clean output directory
  -d, --debug[=<debugPort>] debug mode (optional port else dynamically chosen)
  -D, --dryrun              dry run, generate html reports only
  -e, --env=<env>           value of 'karate.env'
  -f, --format=<formats>[,<formats>...]
                            comma separate report output formats. tilde
                              excludes the output report. html report is
                              included by default unless it's negated.e.g. '-f
                              json,cucumber:json,junit:xml. Possible values
                              [html: Karate HTML, json: Karate JSON, cucumber:
                              json: Cucumber JSON, junit:xml: JUnit XML]
  -g, --configdir=<configDir>
                            directory where 'karate-config.js' is expected
                              (default 'classpath:' or <workingdir>)
  -h, --help                display this help message
  -H, --hook=<hookFactoryClassNames>[,<hookFactoryClassNames>...]
                            class name of a RuntimeHook (or RuntimeHookFactory)
                              to add
  -i, --import=<importFile> import and convert a file
  -j, --jobserver=<jobServerUrl>
                            job server url
  -k, --key=<key>           ssl private key (default: key.pem)
  -m, --mock, --mocks=<mocks>[,<mocks>...]
                            one or more mock server files
  -n, --name=<name>         scenario name
  -o, --output=<output>     directory where logs and reports are output
                              (default 'target')
  -p, --port=<port>         server port (default 8080)
  -P, --prefix=<prefix>     mock server path prefix (context-path)
  -s, --ssl                 use ssl / https, will use 'cert.pem' and 'key.pem'
                              if they exist in the working directory, or
                              generate them
  -S, --serve               app server using --workdir (experimental)
  -t, --tags=<tags>         cucumber tags - e.g. '@smoke,~@skipme' [@ignore is
                              always skipped by default]
  -T, --threads=<threads>   number of threads when running tests
  -w, --workdir=<workingDir>
                            working directory, defaults to '.'
  -W, --watch               watch (and hot-reload) mock server file for changes
```
