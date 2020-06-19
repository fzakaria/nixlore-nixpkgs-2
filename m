From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neomutt: 20200501 -> 20200619
Date: Fri, 19 Jun 2020 20:07:32 +0000
Message-ID: <91110.c646842326@nixpkgs.nixlore.dev>
In-Reply-To: <91110@nixpkgs.nixlore.dev>
References: <91110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91110#issuecomment-646842326
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is elinks mandatory now

Well, kind of. As explained in b8f65212ec43b7671447b3dd83d365d134224a81 this is needed to properly generated the full user manual.

> impact on closure size ?

None:

```
(bump-neomutt) → nix path-info -f . neomutt -S -h
/nix/store/wsmxvnwz48dpici3cnql7dnpbk8r7sjg-neomutt-20200619	 230.4M
(master) → nix path-info -f . neomutt -S -h
/nix/store/lcnwbayhsbsqp7yzmpqnl6242qblgh9w-neomutt-20200501	 253.2M
```

I assume this is thanks ot 3b9a8f54260e20f8eb794aa70fb83d627450c666 which removed references to `.dev` outputs.
