From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Option docs improvements
Date: Mon, 27 Jun 2022 20:05:31 +0000
Message-ID: <179351.rc907753902@nixpkgs.nixlore.dev>
In-Reply-To: <179351.rc907680326@nixpkgs.nixlore.dev>
References: <179351@nixpkgs.nixlore.dev> <179351.rc907680326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179351#discussion_r907753902
X-GitHub-Login: roberth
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

I used it while I couldn't get `blockquote` accepted by the docbook tooling that runs after this. I suppose I could have used a plain old docbook description instead. I'll remove it.
