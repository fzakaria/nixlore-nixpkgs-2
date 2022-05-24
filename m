From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-keyring: unable to create new keyring
Date: Tue, 24 May 2022 13:48:44 +0000
Message-ID: <174099.c1135947876@nixpkgs.nixlore.dev>
In-Reply-To: <174099@nixpkgs.nixlore.dev>
References: <174099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174099#issuecomment-1135947876
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libgnome-keyring` is a deprecated library that should not be used by anything. It was the client-side library for communicating with `gnome-keyring`, now long replaced by libsecret, which talks with `gnome-keyring` over the standard SecretService D-Bus API.

“No such secret collection at path” [comes from libsecret](https://github.com/GNOME/libsecret/blob/efef633efed69ea9ed705e705384a3ac07a338f2/libsecret/secret-collection.c#L664) so that most likely means there is some issue with `gnome-keyring-daemon`.

Just having it running might not be enough – each component might need some extra steps – e.g. `ssh` might need to set `SSH_AUTH_SOCK` environment variable, which, I believe, is only supported when running under `gnome-session`. Though I would expect `secrets` to be pretty straightforward, just claiming a D-Bus name.
