From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gatotray: init at 3.3
Date: Mon, 22 Mar 2021 14:11:20 +0000
Message-ID: <117224.rc598749789@nixpkgs.nixlore.dev>
In-Reply-To: <117224.rc598721522@nixpkgs.nixlore.dev>
References: <117224@nixpkgs.nixlore.dev> <117224.rc598721522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117224#discussion_r598749789
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/gatotray/default.nix b/pkgs/tools/system/gatotray/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +         gchar* value = g_key_file_get_string(pref_file, "Options", s->description, &gerror);
> +-        if(!gerror) *s->value = value;
> ++        if (!gerror) *s->value = value;
> ++        else *s->value = g_strdup(s->default_value);
> +     }
> +     preferences_changed();
> + }
> +EOF

Done.
