From: "softinio" <softinio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plausible: 1.4.4 -> 1.5.1
Date: Sun, 21 May 2023 17:28:28 +0000
Message-ID: <229201.c1556233377@nixpkgs.nixlore.dev>
In-Reply-To: <229201@nixpkgs.nixlore.dev>
References: <229201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229201#issuecomment-1556233377
X-GitHub-Login: softinio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 @kirillrdy can I enlist some advice and direction from you as you have experience of plausible on nix, thanks:

The test running on Linux is failing [this](https://logs.ofborg.org/?key=nixos/nixpkgs.229201&attempt_id=c1e8b8a3-92fa-4a7a-8cde-8eb0c6992a79) but passing under Darwin.
 
This: 
```
Exception: command `curl -c /tmp/cookies localhost:8000/login | grep '_csrf_token' | sed -E 's,.*value="(.*)".*,\1,g'` failed (exit code 1)
``` 

seems to suggest [this part of the test code](https://github.com/NixOS/nixpkgs/blob/a74a4a2f324fb54637a9e2597ef1fdca6ad869c8/nixos/tests/plausible.nix#L37-L39) is the problem. 

However running the command under my own install of nixos it works as I would expect it to. 

I even tried [this variation](https://github.com/NixOS/nixpkgs/blob/eac028e1d64689aa399891455f4097cd9f6605f9/nixos/tests/plausible.nix#L33-L35) of the sed part of the command and it resulted with same error.

I am out of ideas on what's causing this exception, any help or direction to know what to look into next to troubleshoot appreciated all 🙏thanks.
