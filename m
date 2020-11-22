From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dns-over-https: init at 2.2.2
Date: Sun, 22 Nov 2020 07:49:09 +0000
Message-ID: <104530.c731711632@nixpkgs.nixlore.dev>
In-Reply-To: <104530@nixpkgs.nixlore.dev>
References: <104530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104530#issuecomment-731711632
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I'll add just a few notes/comments.

Unbound also supports _serving_ DoH directly now (maybe not nicely in Unbound's NixOS module yet), and perhaps dnsdist is of note.  They don't support the client side (at least Knot Resolver and Unbound)... there I strongly prefer DoT anyway.  For me the only real reason to care for DoH is that some end-clients (browsers notably) decided that they always need the additional HTTP layer in there.

> In my case I have nginx in front of it, and point it at a local unbound.

BTW, the chain _Unbound - DoH proxy - nginx_ feels a bit too long for my personal taste.  And encrypting communication _inside_ localhost doesn't really feel useful, though I understand that sometimes the clients can get some additional information more easily if they bypass the usual OS APIs (getaddrinfo).

On the whole I'm not opposed to this package, though I personally am not interested in it at all.  Perhaps it's just a bit weird to call a package exactly like the protocol itself, especially as DoH seems to be a highly competitive space.
