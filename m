From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [WIP] chromium.withPackages/chromium-extensions: init
Date: Thu, 17 Sep 2020 02:32:56 +0000
Message-ID: <98014.c693771411@nixpkgs.nixlore.dev>
In-Reply-To: <98014@nixpkgs.nixlore.dev>
References: <98014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98014#issuecomment-693771411
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passing a mapping via an environment variable makes a lot of sense. Another option would be a mapping of `nix-store-path -> extension-id`.  It would allow us to manually set the extension id to any desired value via nix. If desired, it could still be based on the sha256 of the extension name. Another option would be to set it to the same id as is used by existing extensions in the chrome web store. Hopefully we could then use the same state as the existing extensions. There may be other conflicting issues associated with using the same extension id. (maybe security?)
