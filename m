From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghorg: init at 1.4.0
Date: Mon, 19 Oct 2020 03:13:52 +0000
Message-ID: <100350.rc507397775@nixpkgs.nixlore.dev>
In-Reply-To: <100350.patch.abb7f225ecbb@nixpkgs.nixlore.dev>
References: <100350@nixpkgs.nixlore.dev> <100350.patch.abb7f225ecbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100350#discussion_r507397775
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/ghorg/default.nix b/pkgs/applications/version-management/git-and-tools/ghorg/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    mkdir -p $HOME/.config/ghorg
> +    cp sample-conf.yaml $HOME/.config/ghorg/conf.yaml
> +  '';
> +
> +  buildFlagsArray = [ "-ldflags=-s -w -X main.version=${version}" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "ghorg allows you to quickly clone all of an orgs, or users repos into a single directory";

Don't cite the software's name in the short `description` string. Also, start it with a capital letter, and don't end with punctuation.

Indeed, I think the "about" description is perfect here:

```suggestion
    description = "Quickly clone an entire org/users repositories into one directory";
```

Also, if you like, add a `longDescription` containing some 

```suggestion
    description = "Quickly clone an entire org/users repositories into one directory";
    longDescription = ''
      ghorg allows you to quickly clone all of an orgs, or users repos into a single 
      directory. This can be useful in many situations including
      - Searching an orgs/users codebase with ack, silver searcher, grep etc..
      - Bash scripting
      - Creating backups
      - Onboarding
      - Performing Audits
    '';
```
