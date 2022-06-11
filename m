From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: markdown option docs
Date: Sat, 11 Jun 2022 00:26:09 +0000
Message-ID: <176146.rc894951763@nixpkgs.nixlore.dev>
In-Reply-To: <176146.patch.320aa2a7910a@nixpkgs.nixlore.dev>
References: <176146@nixpkgs.nixlore.dev> <176146.patch.320aa2a7910a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176146#discussion_r894951763
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/mergeJSON.py b/nixos/lib/make-options-doc/mergeJSON.py
> @@ -41,6 +41,138 @@ def unpivot(options: Dict[Key, Option]) -> Dict[str, JSON]:
> [...]
> +                def not_supported(children, **kwargs):
> +                    raise NotImplementedError("md node not supported yet", name, children, **kwargs)
> +                return not_supported
> +
> +        def text(self, text):
> +            return escape(text)
> +        def paragraph(self, text):
> +            return text + "\n\n"

Should not this be wrapped in `<para>`, example: https://nixos.org/manual/nixos/stable/options.html#opt-services.matrix-synapse.settings.

**Edit:** Never mind, it is still processed by the `parbreak` monstrosity.
