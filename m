From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: fix pkg-config include directory
Date: Sun, 10 Jan 2021 14:31:27 +0000
Message-ID: <108890.c757485761@nixpkgs.nixlore.dev>
In-Reply-To: <108890@nixpkgs.nixlore.dev>
References: <108890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108890#issuecomment-757485761
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! Unfortunately I don't know anything about the cmake infrastructure involved here so I'm not a great reviewer. Wouldn't setting `CMAKE_INSTALL_INCLUDEDIR` make it try to write to it?

Yes, this could happen.

When `vulkan-loader` provides it's own headers in the future, it would try to install them into the `vulkan-headers` path, which will fail due to the folder being read only. This failure would be detected during build time and can be handled accordingly.

I prefer this behavior over a silently failing `substituteInPlace`.
