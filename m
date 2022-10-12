From: "hobyst" <hobyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vita3k: init at 2022-10-09
Date: Wed, 12 Oct 2022 13:36:48 +0000
Message-ID: <195556.c1276187056@nixpkgs.nixlore.dev>
In-Reply-To: <195556@nixpkgs.nixlore.dev>
References: <195556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195556#issuecomment-1276187056
X-GitHub-Login: hobyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@OPNA2608 The issues related with Boost linkage are due to how some Vita3K dependencies sometimes have issues will dynamically-linked libraries in some situations when compiling or configuring the project. The adoption of either vcpkg or Conan is being investigated to ease the management of Boost and other libraries the project needs, but right now the investigation is on halt until Conan 2.0 releases as stable.

The last issue you mention is an issue related to Vita3K not treating the executable directory as read-only and trying to write files to it. This is something that is being worked on as it's something that needs to be fixed to make Vita3K compatible with Flatpak, but it will need an overhaul of where certain files are created and read from during runtime and it might take some time.
