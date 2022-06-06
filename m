From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AdGuardHome settings should have a schema_version
Date: Mon, 06 Jun 2022 00:23:38 +0000
Message-ID: <173938.c1146917108@nixpkgs.nixlore.dev>
In-Reply-To: <173938@nixpkgs.nixlore.dev>
References: <173938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173938#issuecomment-1146917108
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a problem. Thanks for bringing it up.

I need to think about how to fix this, especially in combination with `mutableSettings = true`.
One option would be to automatically set the highest `schema_version`, but that might break backwards compability somewhat often :thinking: Alternatively, we could drop the [`checkPhase`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/adguardhome.nix#L23) and hope for the user to keep it manually in a sane state.

Alternatively, we could force the user to set the schema version by an assertion. That would break the least things and keep the nix-config compatible to future releases.

What do you think about these approaches? Feedback would be great at this point.
