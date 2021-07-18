From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mixxx: Fix udev rules installation
Date: Sun, 18 Jul 2021 13:38:19 +0000
Message-ID: <130551.c882057918@nixpkgs.nixlore.dev>
In-Reply-To: <130551@nixpkgs.nixlore.dev>
References: <130551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130551#issuecomment-882057918
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Originally, mixxx did the right thing = install udev files to `"${CMAKE_INSTALL_SYSCONFDIR}/udev/rules.d"` - see https://github.com/mixxxdj/mixxx/blob/e0bca241793926e4d57ad9e8c817fd5d7e0e5c54/CMakeLists.txt#L1146-L1151

Later they changed the behaviour and they install to `"${MIXXX_INSTALL_DATADIR}/udev/rules.d"` - see https://github.com/mixxxdj/mixxx/blob/2.3.0/CMakeLists.txt#L1378

Sigh.

They added this block to explain what to do and this PR does exactly this:

https://github.com/mixxxdj/mixxx/blob/2.3.0/CMakeLists.txt#L1381-L1392

+1 with small improvement where we could add explanation - see the suggestion below
