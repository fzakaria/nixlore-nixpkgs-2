From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: add afterservices option
Date: Sun, 25 Apr 2021 03:45:17 +0000
Message-ID: <120024.c826246069@nixpkgs.nixlore.dev>
In-Reply-To: <120024@nixpkgs.nixlore.dev>
References: <120024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120024#issuecomment-826246069
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse thanks for the comment!
I agree with you actually.

However I feel this is a footgun, or at least a nuisance. You shouldn't have to find out that your production config is wrong.
Is there somewhere where it would be appropriate to add a comment? Something in the lines of
```
remember that vector config defines a topology. Depending on the config you might have to adjust the `systemd.service.vector.requires`
```
Or something in the like.
The idea being to help people configure vector correctly out of the box.
