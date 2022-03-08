From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mattermost: add secretFile option for declarative configs (again)
Date: Tue, 08 Mar 2022 11:35:37 +0000
Message-ID: <162479.rc821578870@nixpkgs.nixlore.dev>
In-Reply-To: <162479.rc817685533@nixpkgs.nixlore.dev>
References: <162479@nixpkgs.nixlore.dev> <162479.rc817685533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162479#discussion_r821578870
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mattermost.nix b/nixos/modules/services/web-apps/mattermost.nix
> @@ -184,6 +184,25 @@ in
> [...]
> +
> +          Note that this merging will result in overwriting options which are
> +          set declaratively.
> +
> +          if <option>services.mattermost.mutableConfig"</option>
> +          is set to <literal>true</literal>, then this option has no effect.
> +        '';
> +      };

That's indeed be a simpler solution (though tbh I quite like having the secret file having essentially the same nice hierarchical structure as the config itself, but that's just personal preference).

I'm not sure why I didn't do it that way — probably I wasn't aware mattermost could be configured via environment variables, or perhaps that even got added in the year since I originally wrote this PR?
