From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 113.0.5672.126 -> 114.0.5735.90
Date: Tue, 06 Jun 2023 18:46:43 +0000
Message-ID: <235970.c1579280471@nixpkgs.nixlore.dev>
In-Reply-To: <235970@nixpkgs.nixlore.dev>
References: <235970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235970#issuecomment-1579280471
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The proper solution is to remove the version checks from the nix expressions though, e.g.

Yes, the purpose of those warnings is for us to know when to remove old conditionals that aren't required anymore. The warning basically means to remove the conditional but keep the code (i.e., make it unconditional), e.g. ("it" refers to the conditional):
```
trace: warning: chromium: ungoogled version 114.0.5735.90 is newer than a conditional bounded at 114. You can safely delete it.
```

I've taken the liberty to update your PR accordingly since we should merge this ASAP due to the security fixes.

> But you're right, I'll see if I can improve the warning message and comments and remove the conditionals

Feel free to open a dedicated PR for this. Version bumps should have no other changes to make reviewing, merging, backporting, etc. faster/easier. Thanks :)
