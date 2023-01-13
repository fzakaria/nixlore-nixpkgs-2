From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] resholve: mark it as knownVulnerabilities, allow resholve-utils usage
Date: Fri, 13 Jan 2023 02:17:12 +0000
Message-ID: <210078.rc1068851600@nixpkgs.nixlore.dev>
In-Reply-To: <210078.patch.1d77a869046c@nixpkgs.nixlore.dev>
References: <210078@nixpkgs.nixlore.dev> <210078.patch.1d77a869046c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210078#discussion_r1068851600
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/resholve.nix b/pkgs/development/misc/resholve/resholve.nix
> @@ -50,5 +51,6 @@ python27.pkgs.buildPythonApplication {
>      license = with licenses; [ mit ];
>      maintainers = with maintainers; [ abathur ];
>      platforms = platforms.all;
> +    knownVulnerabilities = [ "resholve depends on python27 that is EOL" ];

```suggestion
    knownVulnerabilities =  [ ''
      resholve depends on python27 (EOL). While it's safe to
         run on trusted input in the build sandbox, you should
         avoid running it on untrusted input.
    '' ];
```

Would like this to be specific enough for people who aren't up on the python2 situation evaluate the risk well enough to decide whether or not to permit it. WDYT?
