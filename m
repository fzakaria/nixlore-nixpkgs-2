From: "silviogutierrez" <silviogutierrez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wait-for-it: init at unstable-2020-02-05
Date: Thu, 04 Jun 2020 18:42:15 +0000
Message-ID: <89493.c639043251@nixpkgs.nixlore.dev>
In-Reply-To: <89493@nixpkgs.nixlore.dev>
References: <89493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89493#issuecomment-639043251
X-GitHub-Login: silviogutierrez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there,

That's a great question. I think my reasoning here is that it's a *very* popular bash script for a *very* popular need: waiting for arbitrary services to start. This is *especially* useful when running Nix inside docker: it unlocks the ability to run more than one process in a single image.

It's such a popular task that it's even in the docker documentation, with a fragile, non-standard hack to do so: https://docs.docker.com/config/containers/multi-service_container/

My use case is the above, and just as you suggest, I'm basically using a checked-in derivation locally and doing `(import ./wait-for-it)` in my inputs. The file looks like this:
```nix
with import <nixpkgs> { };

stdenv.mkDerivation rec {
  name = "wait-for-it-${version}";
  version = "1.0";

  src = fetchFromGitHub {
    owner = "vishnubob";
    repo = "wait-for-it";
    rev = "c096cface5fbd9f2d6b037391dfecae6fde1362e";
    sha256 = "1k1il4bk8l2jmfrrcklznc8nbm69qrjgxm20l02k01vhv2m2jc85";
  };
    installPhase =
        ''
            mkdir -p $out/bin
            cp ./wait-for-it.sh $out/bin
        '';

  buildInputs = [];
}
```
So to your point: if you think of this as a "binary" that waits for services, I argue it's very useful. The language it's written in being orthogonal. In a way, no different than python packages that we have in nix that require no compilation. Why don't we use pip or clone those as well?

On the other hand, if you still oppose - which I completely understand - I'd love some guidance *and* ways to contribute towards making it even more lightweight to "source" shell scripts from GitHub repos without needing files like the one I pasted above. I *love* the nix infrastructure and plumbing, so a single one liner like importScript or something to add to repos would go a long way.

Thanks for all the work on nix. No joke, it's changed my life.
