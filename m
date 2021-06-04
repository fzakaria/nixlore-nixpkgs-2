From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: 0.13.1 -> 0.14.0
Date: Fri, 04 Jun 2021 15:51:53 +0000
Message-ID: <125655.c854830998@nixpkgs.nixlore.dev>
In-Reply-To: <125655@nixpkgs.nixlore.dev>
References: <125655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125655#issuecomment-854830998
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The rdkafka thing is basically some feature to enable kafka. Should we have a flag to mark it as optional and drop it by default. I personally don't use kafka but I don't know what the majority of users does.

Kafka is one of the number one source/sinks for a tool like Vector, in my experience. Ideally we should keep it, IMO (though frankly rdkafka is a rather tiresome dependency, in my experience.)

> if we leave rdkafka in and don't care that much about closure size, should be not enable the disk-buffer feature based on leveldb. I'm not even sure what that feature exactly is, but I'm guessing it's a performance improvement.

Yes, but IIRC I removed leveldb support largely because it was broken on AArch64 at the time and I hadn't taken time to re-enable it. If it can be enabled, it should. (Frankly, the use of leveldb is supremely annoying as well, not only because it seems poorly supported on AArch64 but because it adds a whole bunch of C code that Cargo needs to deal with; the only pure Rust alternative I can think of at the moment is a library like `sled` which is unfortunately not yet ready.)
