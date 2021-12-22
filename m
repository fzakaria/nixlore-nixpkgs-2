From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb2 service: don't use dynamic user
Date: Wed, 22 Dec 2021 11:55:33 +0000
Message-ID: <151613.c999521043@nixpkgs.nixlore.dev>
In-Reply-To: <151613@nixpkgs.nixlore.dev>
References: <151613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151613#issuecomment-999521043
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed, though I'm not sure how to proceed here. First we need to somehow recreate the issue, which I believe only happens under heavy ingestion loads. One way would be to try and spam an instance with measurements, and see if this triggers it. Once triggered, it's quite persistent -- I think the error happens even under no load.

One possible problem is that `influxdb` somehow doesn't play nice with symlinks (which are there in the state directory path when `DynamicUser = true`).
