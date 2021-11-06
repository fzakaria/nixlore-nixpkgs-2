From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picoscope: init at 6.14.44-4r5870
Date: Sat, 06 Nov 2021 08:57:06 +0000
Message-ID: <123511.c962421032@nixpkgs.nixlore.dev>
In-Reply-To: <123511@nixpkgs.nixlore.dev>
References: <123511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123511#issuecomment-962421032
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke darwin eval for me:
```
error: attribute 'x86_64-darwin' missing

       at /Users/misuzu/.cache/nixpkgs-review/pr-144840/nixpkgs/pkgs/applications/science/electronics/picoscope/default.nix:49:5:

           48|   sources =
           49|     (builtins.fromJSON (builtins.readFile ./sources.json)).${stdenv.system};
             |     ^
           50|   scopePkg = name:

       … while evaluating the attribute 'version'

       at /Users/misuzu/.cache/nixpkgs-review/pr-144840/nixpkgs/pkgs/applications/science/electronics/picoscope/default.nix:76:30:

           75|   pname = "picoscope";
           76|   inherit (sources.picoscope) version;
             |                              ^
           77|
```
