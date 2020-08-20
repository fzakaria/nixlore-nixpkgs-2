From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: django is causing diskcache to be disabled in Python
Date: Thu, 20 Aug 2020 07:09:46 +0000
Message-ID: <95725.c677389963@nixpkgs.nixlore.dev>
In-Reply-To: <95725@nixpkgs.nixlore.dev>
References: <95725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95725#issuecomment-677389963
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai you need to override the python package set itself:
```nix
let python3 = pkgs.python3.override {
  packageOverrides = self: super: {
    django = super.django_1_11;
  };
};
in <what_you_need_to_do_here>
```
Doing this, you end up with a package set where `django` means `django_1_11` and therefore all packages built around django use 1.11. You might have to adapt it slightly to your situation, but this is the overall idea.
