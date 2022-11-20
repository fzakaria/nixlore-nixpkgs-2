From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitea doesn't work for user other than `gitea`
Date: Sun, 20 Nov 2022 16:09:13 +0000
Message-ID: <201672.c1321169996@nixpkgs.nixlore.dev>
In-Reply-To: <201672@nixpkgs.nixlore.dev>
References: <201672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201672#issuecomment-1321169996
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What if a user wanted to automatically create a user with a different name? I.e., `git`.

then ... just do it?

```nix
{
  services.gitea.user = "git";

  users.users.git = {
    description = "Git Service";
    home = "/var/lib/git";
    useDefaultShell = true;
    group = "git";
    isSystemUser = true;
  };
```
