From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 7.3.5 -> 21.0.0
Date: Sun, 28 Feb 2021 22:43:44 +0000
Message-ID: <114693.c787538170@nixpkgs.nixlore.dev>
In-Reply-To: <114693@nixpkgs.nixlore.dev>
References: <114693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114693#issuecomment-787538170
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird flex, but here it is running on an aarch64 desktop^W phone.

photos
![dbeaver1](https://user-images.githubusercontent.com/132835/109436192-6c3b4b00-79ec-11eb-81a1-1242d962467f.jpg)
![dbeaver2](https://user-images.githubusercontent.com/132835/109436193-6cd3e180-79ec-11eb-9187-1b8ff1693c60.jpg)

The changes I did to make it run, they are **not** change propositions, but a proof of concept showing the build should work.

https://gist.github.com/45e28c83bda842b5a1b8f36cc5dbeef8

Let me explain. The `aarch64` environment(?) in the `pom.xml` file is [not activated by default](https://github.com/dbeaver/dbeaver/blob/131e2d2ff86892ca88051c7442632b2c67335dc4/pom.xml#L152-L154). I don't know maven. I guess if we "activated" it, rather than whatever the default is, it would be built just fine.

If we don't *force* aarch64, it will build something on aarch64, but it will be an x86_64 binary! Weird! (But probably expected.)
