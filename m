From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doas: refactor config generation
Date: Fri, 17 Mar 2023 14:41:17 +0000
Message-ID: <221632.c1473948242@nixpkgs.nixlore.dev>
In-Reply-To: <221632@nixpkgs.nixlore.dev>
References: <221632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221632#issuecomment-1473948242
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMHO, you should use an `extraRule` for `wheel` with all of those settings; I _think_ that should cause the "default" wheel rule to be replaced...

It doesn't get replaced. You get a second line. Which is why I suggested those options. But your words make sense.

Edit:

If I keep the following in my config:

```
security.doas = {
  enable = true;
  extraRules = [{
    groups = [ "wheel" ];
    persist = true;
    setEnv = [ "LANG" "LC_ALL" "TZ" "EDITOR" "VISUAL" ];
  }];
};
```

I get:

```
# To modify this file, set the NixOS options
# `security.doas.extraRules` or `security.doas.extraConfig`. To
# completely replace the contents of this file, use
# `environment.etc."doas.conf"`.

# "root" is allowed to do anything.
permit nopass keepenv root

# extraRules

permit     setenv { SSH_AUTH_SOCK TERMINFO TERMINFO_DIRS  } :wheel

permit   persist  setenv { SSH_AUTH_SOCK TERMINFO TERMINFO_DIRS LANG LC_ALL TZ EDITOR VISUAL } :wheel

# extraConfig
```

I have to use `lib.mkForce` to remove the first line.
