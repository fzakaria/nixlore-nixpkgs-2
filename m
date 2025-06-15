From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Sun, 15 Jun 2025 22:01:50 +0000
Message-ID: <260006.c2974713682@nixpkgs.nixlore.dev>
In-Reply-To: <260006@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#issuecomment-2974713682
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> one question How can I define `disco_item` in this case?

i think this is what you want:

```nix
  services.prosody.virtualHosts."chat.domain.example".settings = {
    disco_items = [
      [ "upload.example.org" "file sharing service (this name is optional)" ]
    ];
  };
```

that will produce the following configuration:
```lua
VirtualHost "chat.domain.example"
disco_items = { { "upload.example.org", "file sharing service (this name is optional)" } }
enabled = true
modules_disabled = {  }
modules_enabled = {  }
```

---

as far as merging goes... i welcome anyone interested in getting this merged to rebase the module and deal with merge conflicts :+1:
personally i have been running this for a long time now, since before this PR was opened... no problems
