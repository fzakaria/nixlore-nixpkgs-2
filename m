From: "neonfuz" <neonfuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .xprofile is being sourced twice
Date: Sun, 04 Jul 2021 03:15:52 +0000
Message-ID: <119513.c873506384@nixpkgs.nixlore.dev>
In-Reply-To: <119513@nixpkgs.nixlore.dev>
References: <119513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119513#issuecomment-873506384
X-GitHub-Login: neonfuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a little workaround, you can add "include guards" to your .xprofile:
```
if [ -z $_XPROFILE_SOURCED ]; then
  export _XPROFILE_SOURCED=1
  
  # everything goes here

fi
```

Any code in the if block will only be executed once. Not ideal but it works until this bug gets fixed.
