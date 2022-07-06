From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authelia: init at 4.36.2
Date: Wed, 06 Jul 2022 20:16:55 +0000
Message-ID: <180381.c1176671374@nixpkgs.nixlore.dev>
In-Reply-To: <180381@nixpkgs.nixlore.dev>
References: <180381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180381#issuecomment-1176671374
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Authelia's build process is kind of complicated 

I would disagree: at least at the first glance, Authelia seems like a fairly standard application: a Go backend, and a JS frontend (that is bundled, and then served by the Go app).

The only thing that stands out is the use of PNPM and `pnpm-lock.yaml` - I'm not sure how best to package that up. Perhaps [pnpm2nix](https://github.com/nix-community/pnpm2nix) can help. If the frontend proves problematic to build, we could use the `authelia-v4.36.2-public_html.tar.gz` tarball: these seem to be pre-built frontend assets. 

The compilation of the Go app itself is as simple as:

```nix
{ buildGoModule, fetchFromGitHub, lib }:
buildGoModule rec {
  pname = "authelia";
  version = "4.36.2";
  src = fetchFromGitHub {
    owner = pname;
    repo = pname;
    rev = "v${version}";
    sha256 = "W0xkm/rsFLg34Amx4LuR21+2EsLVSGRa5D7VoM3THgw=";
  };
  vendorSha256 = "6EVEP7eIwW8rQIoV3N4qjr8HsS6+yTlD3Ox19Y8GL4w=";
  doCheck = false; # TODO: TestShouldRaiseErrorWhenClientDoesNotSkipVerify fails
}
```

I don't think patching the binary as the primary way of packaging this is warranted.

---

Nevertheless, I'll leave a few comments about this PR as it exists now.
