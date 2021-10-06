From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support setting defaults for security.acme.certs
Date: Wed, 06 Oct 2021 20:28:32 +0000
Message-ID: <138478.c937071211@nixpkgs.nixlore.dev>
In-Reply-To: <138478@nixpkgs.nixlore.dev>
References: <138478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138478#issuecomment-937071211
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this is quite an interesting idea. Setting "defaults" or common configuration in that way would simplify configuration (even if you could technically do this already with some `commonCertConfig // { newValues }` style attrset updating) and as you say makes it possible for auto config of other stuff.

I don't think it would be too much work to do either due to the way the module works. We already do this with `security.acme.email` & `security.acme.certs.<cert>.email`, so I don't see why not for the other things.

I'll put it on my to-do list for next time I do an update to the module, but if you want to try it yourself by all means have a go! Looking at the logic around `secuirty.acme.email` would definitely be a good starting point, and all you would likely need to do is duplicate it for the other options. iirc, all we do is set the default of the `security.acme.certs.<cert>.email` option to `config.security.acme.email`, so all you need to do is add the relevant new options + update the defaults for the cert-specific options.
