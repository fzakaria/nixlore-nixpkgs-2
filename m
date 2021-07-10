From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Oracle Cloud Image - tracking issue
Date: Sat, 10 Jul 2021 21:32:13 +0000
Message-ID: <129891.c877707357@nixpkgs.nixlore.dev>
In-Reply-To: <129891@nixpkgs.nixlore.dev>
References: <129891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129891#issuecomment-877707357
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far it sounds like folks are kexec-ing into a naive KVM NixOS image with success. This makes me think that a relatively simple GHA workflow could be authored that:

- builds image
- uploads to Oracle Cloud blob storage
- create Oracle Cloud image from the blob storage URI
- (??) make these images public so that our users can pull them

I know in Azure this is not feasible because the owning organization has to pay for out-going bandwidth. I don't know if this is the case for Oracle or not.

Finally, a detail I left out -- it might be "important" for us to do this because free-tier users can not use custom images. Having official NixOS images available means that users could try Oracle Cloud + NixOS + aarch64 without having to pay for anything.
