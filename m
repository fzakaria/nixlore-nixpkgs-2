From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] guake: 3.6.3 -> 3.9.0
Date: Wed, 12 Oct 2022 07:43:06 +0000
Message-ID: <195210.c1275730493@nixpkgs.nixlore.dev>
In-Reply-To: <195210@nixpkgs.nixlore.dev>
References: <195210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195210#issuecomment-1275730493
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do.

That looks like a bug in Guake – on first launch the `schema-version` setting will be an empty string:

https://github.com/Guake/guake/blob/50c19446b5e6ffde10f0d4f849259d723054b9bd/guake/data/org.guake.gschema.xml#L10

but Guake expects it to match the Guake version, or it will attempt to recompile the schema:

https://github.com/Guake/guake/blob/50c19446b5e6ffde10f0d4f849259d723054b9bd/guake/guake_app.py#L121

They should probably modify the default value in the `gschemas.xml` at build time and then compare the [default value](https://docs.gtk.org/gio/method.SettingsSchemaKey.get_default_value.html) at runtime.
