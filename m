From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/make-options-doc: render with markdown-it-py
Date: Thu, 19 Jan 2023 21:41:32 +0000
Message-ID: <211598.rc1081897098@nixpkgs.nixlore.dev>
In-Reply-To: <211598.patch.f73d97ddfa84@nixpkgs.nixlore.dev>
References: <211598@nixpkgs.nixlore.dev> <211598.patch.f73d97ddfa84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211598#discussion_r1081897098
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/mergeJSON.py b/nixos/lib/make-options-doc/mergeJSON.py
> @@ -104,7 +104,7 @@ def admonition(self, text, kind):
>          if kind not in admonitions:
>              raise NotImplementedError(f"admonition {kind} not supported yet")
>          tag = admonitions[kind]
> -        return f"<{tag}><para>{text.rstrip()}</para></{tag}>"
> +        return f"<para><{tag}>{text.rstrip()}</{tag}></para>"

Is there a reason we need to wrap these elements in paragraphs? IIRC, they can be used stand-alone in most context `para` can.
