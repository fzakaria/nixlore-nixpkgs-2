From: "cherryblossom000" <cherryblossom000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to manually replicate/reproduce/obtain the sha256 hash specified in Nix with fetchgit or fetchFromGitHub?
Date: Thu, 28 Oct 2021 09:34:59 +0000
Message-ID: <191128.c1246030466@nixpkgs.nixlore.dev>
In-Reply-To: <191128@nixpkgs.nixlore.dev>
References: <191128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191128#issuecomment-1246030466
X-GitHub-Login: cherryblossom000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the preferred way to do it now (as of [Nix 2.2](https://nixos.org/manual/nix/stable/#ssec-relnotes-2.2)) is using an SRI hash.

```shell
$ git clone --depth 1 https://github.com/owner/repo path/to/clone
# blah blah
$ git -C path/to/clone rev-parse HEAD
65bb66d364e0d10d00bd848a3d35e2755654655b
$ rm -r path/to/clone/.git
$ nix hash-path path/to/clone
sha256-8EUDsWeTeZwJNrtjEsUNLMt9I9mjabPRBZG83u7xtPw=
```

```nix
fetchFromGitHub {
  owner = "owner";
  repo = "repo";
  rev = "65bb66d364e0d10d00bd848a3d35e2755654655b";
  hash = "sha256-8EUDsWeTeZwJNrtjEsUNLMt9I9mjabPRBZG83u7xtPw=";
}
```

As a new Nix user, this took me a really long time to figure out as I didn't realise the sha256 hash outputted in the error message with the trick of using a garbage hash was not the same as the part after the `sha256-` in these new hashes.\*

Hopefully this can help some other people coming from Google.

\*EDIT: I'm not sure when this changed, but I'm now using Nix v2.5.1 and the error message is like this:

```
specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
   got:    sha256-8EUDsWeTeZwJNrtjEsUNLMt9I9mjabPRBZG83u7xtPw=
```

This is different from the old version:

```
wanted: sha256:0000000000000000000000000000000000000000000000000000
got:    sha256:1z5ly7pdxg4i0p8v6sd3v4ipvjrc1p2i4qxv6q4rqyckcyqh6igh
```

The old version uses base32, and the new version uses base64.

```sh
$ nix hash to-base32 sha256-8EUDsWeTeZwJNrtjEsUNLMt9I9mjabPRBZG83u7xtPw=
1z5ly7pdxg4i0p8v6sd3v4ipvjrc1p2i4qxv6q4rqyckcyqh6igh
$ nix hash to-base64 sha256:1z5ly7pdxg4i0p8v6sd3v4ipvjrc1p2i4qxv6q4rqyckcyqh6igh
8EUDsWeTeZwJNrtjEsUNLMt9I9mjabPRBZG83u7xtPw=
$ nix hash to-sri sha256:1z5ly7pdxg4i0p8v6sd3v4ipvjrc1p2i4qxv6q4rqyckcyqh6igh
sha256-8EUDsWeTeZwJNrtjEsUNLMt9I9mjabPRBZG83u7xtPw=
```

In short:

- old hash: `sha256:base32encoding`
- new (SRI) hash: `sha256-base64encoding`
