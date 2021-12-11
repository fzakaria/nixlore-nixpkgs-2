From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: todoist-electron had been broken recently on 21.11-beta
Date: Sat, 11 Dec 2021 16:35:00 +0000
Message-ID: <147319.c991704614@nixpkgs.nixlore.dev>
In-Reply-To: <147319@nixpkgs.nixlore.dev>
References: <147319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147319#issuecomment-991704614
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

todoist-electron works fine for me with the following override:

```nix
  (self: super: {
    todoist-electron = super.todoist-electron.override {
      electron = super.electron_15;
    };
  })
```

Electron 16 was made the default quite recently in d421ffb4832b176675aa82e83921e3a41b4f9700.

This kind of problem has happened before with todoist-electron, in #116101.
