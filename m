From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: add ChatGPT.nvim
Date: Tue, 20 Dec 2022 01:01:52 +0000
Message-ID: <206938.c1358694193@nixpkgs.nixlore.dev>
In-Reply-To: <206938@nixpkgs.nixlore.dev>
References: <206938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206938#issuecomment-1358694193
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was thinking if something needs to be done in the overrides.nix

I think this might be what you wanted

```nix
{
  # ...
  ChatGPT-nvim = super.ChatGPT-nvim.overrideAttrs (old: {
    dependencies = with self; [ nui-nvim plenary-nvim telescope-nvim ];
  });
  # ...
}
```
