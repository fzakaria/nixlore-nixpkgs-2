From: "Zhen-hao" <Zhen-hao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add muc_max_occupants and muc_access_whitelist to prosody or jitsi
Date: Mon, 06 Mar 2023 07:39:37 +0000
Message-ID: <123653.c1455614175@nixpkgs.nixlore.dev>
In-Reply-To: <123653@nixpkgs.nixlore.dev>
References: <123653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123653#issuecomment-1455614175
X-GitHub-Login: Zhen-hao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see [this commit](https://github.com/NixOS/nixpkgs/commit/ce0c39be0b40c38e8f7927d0fb0cfabac378ea93) by @[mmilata](https://github.com/NixOS/nixpkgs/commits?author=mmilata). 
I tried to add the following to my `services.prosody` but it is not doing anything.

```nix
muc = [
        {
          domain = myhostName;
          extraConfig = ''
            modules_enabled = {
                "muc_meeting_id";
                "muc_domain_mapper";
                "muc_max_occupants"; 
            }
            muc_max_occupants = "2"
          '';
        }
      ];
```
