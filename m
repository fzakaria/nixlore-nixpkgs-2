From: "RicArch97" <RicArch97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtklock: init at 2.0.1
Date: Mon, 22 Aug 2022 21:55:49 +0000
Message-ID: <186055.c1223162054@nixpkgs.nixlore.dev>
In-Reply-To: <186055@nixpkgs.nixlore.dev>
References: <186055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186055#issuecomment-1223162054
X-GitHub-Login: RicArch97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package builds just fine;

Result of `nixpkgs-review pr 186055` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- gtklock

I specifically checked the `/etc/pam.d/gtklock` file on Void linux, which has the contents `auth include login`, so I assume on NixOS you would then specfically set
```nix
security.pam.services.gtklock = {
  text = ''
    auth include login
  '';
};
```
Anyways running gtklock from the terminal works fine after setting the PAM permission.
