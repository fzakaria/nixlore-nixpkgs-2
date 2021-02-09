From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlp: init at 2.4.6
Date: Tue, 09 Feb 2021 20:29:25 +0000
Message-ID: <91291.rc573213988@nixpkgs.nixlore.dev>
In-Reply-To: <91291.rc573180017@nixpkgs.nixlore.dev>
References: <91291@nixpkgs.nixlore.dev> <91291.rc573180017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91291#discussion_r573213988
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27479,6 +27479,14 @@ in
>  
>    octopus = callPackage ../applications/science/chemistry/octopus { };
>  
> +  openlp = libsForQt5.callPackage ../applications/misc/openlp { };
> +  openlpFull = openlp.override {

> different name attribute is needed as well for nix-env

...which applies maybe also for a couple of other packages:

`[ "connmanFull" "curlFull" "mjpegtoolsFull" "octaveFull" "pythonFull" "python2Full" "python27Full" "python3Full" "python36Full" "python37Full" "python38Full" "python39Full" "krb5Full" "pulseaudioFull" "samba4Full" "sambaFull" "gitFull" "polybarFull" "wineFull" ]`

says

```nix
{ pkgs ? import ./. {} }:
let
  attrNames = 
    [ "connman" "curl" "mjpegtools" "octave"
      "python" "python2" "python27" "python3" "python36" "python37" "python38" "python39"
      "harfbuzz" "krb5" "pulseaudio" "samba4" "samba" "codeblocks" "git" "polybar" "wine"
      "mercurial" # mercurial is the negative test case: its plain and Full names are distinct
    ];
  filtered = builtins.filter (n: pkgs."${n}".name == pkgs."${n}Full".name) attrNames;
in map (n: "${n}Full") filtered
```

For which of those is it unnecessary?
