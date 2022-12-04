From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.opentimestamps: 0.4.2 -> 0.4.3
Date: Sun, 04 Dec 2022 11:03:04 +0000
Message-ID: <204429.rc1038950091@nixpkgs.nixlore.dev>
In-Reply-To: <204429.patch.16b303d65b27@nixpkgs.nixlore.dev>
References: <204429@nixpkgs.nixlore.dev> <204429.patch.16b303d65b27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204429#discussion_r1038950091
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/opentimestamps-client/default.nix b/pkgs/tools/misc/opentimestamps-client/default.nix
> @@ -22,5 +22,6 @@ buildPythonApplication rec {
>      description = "Command-line tool to create and verify OpenTimestamps proofs";
>      homepage = "https://github.com/opentimestamps/opentimestamps-client";
>      license = lib.licenses.lgpl3;
> +    maintainers = with maintainers; [ erikarvstedt ];

This line does not evaluate. Replace 

```
meta = {
```

above with

```
meta = with lib; {
```

(you can also refactor `license` after this change).
