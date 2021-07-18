From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mixxx: udev rules not installed properly
Date: Sun, 18 Jul 2021 13:38:13 +0000
Message-ID: <130544.c882057908@nixpkgs.nixlore.dev>
In-Reply-To: <130544@nixpkgs.nixlore.dev>
References: <130544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130544#issuecomment-882057908
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Originally, mixxx did the right thing = install udev files to `"${CMAKE_INSTALL_SYSCONFDIR}/udev/rules.d"` - see https://github.com/mixxxdj/mixxx/blob/e0bca241793926e4d57ad9e8c817fd5d7e0e5c54/CMakeLists.txt#L1146-L1151

Later they changed the behaviour and they install to `"${MIXXX_INSTALL_DATADIR}/udev/rules.d"` - see https://github.com/mixxxdj/mixxx/blob/2.3.0/CMakeLists.txt#L1378

Sigh.
