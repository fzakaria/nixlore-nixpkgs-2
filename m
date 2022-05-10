From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinystatus: init at unstable-2021-07-09
Date: Tue, 10 May 2022 20:00:08 +0000
Message-ID: <172373.c1122805672@nixpkgs.nixlore.dev>
In-Reply-To: <172373@nixpkgs.nixlore.dev>
References: <172373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172373#issuecomment-1122805672
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also there looks like a hash mismatch. Every time you change `postFetch` you must be invalidating the sha since this is a Fixed Output Derivation.

---

Also now that I think about it patch shebangs and wrapping will give different versions of bash/curl/nc/ping etc for linux and darwin so just using fetchFromGithub here isn't going to work. Its fine for fonts since we're just saving the files as is.

I'd update this to something a bit like this:

```

{ lib, stdenvNoCC, fetchFromGitHub }:

stdenvNoCC.mkDerivation rec {
  pname = "tinystatus";
  version = "unstable-2021-07-09";
  fetchFromGitHub {
    owner = "bderenzo";
    repo = "tinystatus";
    rev = "fc128adf240261ac99ea3e3be8d65a92eda52a73";
    sha256 = "sha256-X9AKqL2OmdXHDvGA4AwMJUz36rrTobMi4i8zKRe8gDA=";
  }

  installPhase = ''
    runHook preInstall
    install -Dm644 tinystatus $out/bin/tinystatus
    # wrap $out/bin/tinystatus with deps here
    runHook postInstall
  '';

  meta = with lib; {
    description = "A static HTML status page generator written in pure shell.";
    homepage = "https://github.com/bderenzo/tinystatus";
    license = licenses.mit;
    platforms = platforms.unix;
    maintainers = [ maintainers.matthewcroughan ];
  };
}
```

patch shebangs **should** be automatic with mkDerivation

and then commit and PR should be `init at unstable-2021-07-09`
