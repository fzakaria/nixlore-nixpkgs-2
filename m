From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cacert: fix certificate denylist
Date: Tue, 01 Dec 2020 12:21:54 +0000
Message-ID: <105568.rc533367932@nixpkgs.nixlore.dev>
In-Reply-To: <105568.patch.87f46764926f@nixpkgs.nixlore.dev>
References: <105568@nixpkgs.nixlore.dev> <105568.patch.87f46764926f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105568#discussion_r533367932
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/cacert/default.nix b/pkgs/data/misc/cacert/default.nix
> @@ -66,6 +66,12 @@ stdenv.mkDerivation {
>    setupHook = ./setup-hook.sh;
>  
>    passthru.updateScript = ./update.sh;
> +  passthru.tests = {
> +    # Test that building this derivation with a blacklist works, and that UTF-8 is supported.
> +    blacklist-utf8 = (cacert.override {
> +      blacklist = [ "CFCA EV ROOT" "NetLock Arany (Class Gold) Főtanúsítvány" ];

Picking up the discussion started on IRC: How can we ensure that the certificates that are blacklisted are actually being execuded or in other words that they are part of the input set.

My rough idea would be to do it like this:

```nix
{
blacklist-utf8 =
let
  blacklist = [ "CFCA EV ROOT" "NetLock Arany (Class Gold) Főtanúsítvány" ];
in runCommand "verify-the-cacert-filter-output" {
  cacertWithExludes = cacert.override { inherit blacklist; };
  inherit cacert;
} ''
  ${lib.concatStrigsSepMap "\n" (entry: "grep -q '${entry}'  $cacert || ({ echo "CA ${entry} is not part of the ca certificates (anymore). Consider picking another candidate." >&2; exit 1; })") blacklist}

  ${lib.concatStrigsSepMap "\n" (entry: "grep -v -q '${entry}'  $cacertWithExcludes || ({ echo "CA ${entry} is *still* part of the ca certificates. Our filtering code seems to be broken." >&2; exit 1; })") blacklist}

  touch $out
'';
}
```
