From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Option docs improvements
Date: Mon, 27 Jun 2022 18:30:05 +0000
Message-ID: <179351.rc907680326@nixpkgs.nixlore.dev>
In-Reply-To: <179351.patch.7c81905344bd@nixpkgs.nixlore.dev>
References: <179351@nixpkgs.nixlore.dev> <179351.patch.7c81905344bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179351#discussion_r907680326
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/mergeJSON.py b/nixos/lib/make-options-doc/mergeJSON.py
> @@ -57,19 +57,24 @@ def _get_method(self, name):
> [...]
> +            return "<literallayout>\n</literallayout>"
>          def codespan(self, text):
> -            return f"<literal>{text}</literal>"
> +            return f"<literal>{escape(text)}</literal>"
>          def block_code(self, text, info=None):
> -            info = f" language={quoteattr(info)}" if info is not None else ""
> -            return f"<programlisting{info}>\n{text}</programlisting>"
> +            if info == "{=docbook}":

not sure having that hatch is such a great thing. we'll have to make some adjustment to the documentation to get it to work as markdown anyway, and if we have a hatch we have one more place to keep in mind when we finally axe docbook.

do you have a special use in mind where this is necessary? maybe a few more extension to the renderer would be better.
