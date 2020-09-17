From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [WIP] chromium.withPackages/chromium-extensions: init
Date: Thu, 17 Sep 2020 05:23:35 +0000
Message-ID: <98014.c693886110@nixpkgs.nixlore.dev>
In-Reply-To: <98014@nixpkgs.nixlore.dev>
References: <98014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98014#issuecomment-693886110
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another option would be a mapping of nix-store-path -> extension-id. It would allow us to manually set the extension id to any desired value via nix. If desired, it could still be based on the sha256 of the extension name.

Yes, perhaps it would be more robust to control the id in nix rather than in patched chromium. However I think it would be a slightly more involved patch because `GenerateIdForPath` appears to be used at least one other relevant place in the code base to load unpacked extensions and it should still perform it's function if a non-store path is passed to it.

> Another option would be to set it to the same id as is used by existing extensions in the chrome web store. Hopefully we could then use the same state as the existing extensions. There may be other conflicting issues associated with using the same extension id. (maybe security?)

I'm not sure sharing state with webstore-installed extensions by default is desirable. I also don't think it would work out of the box anyway since chromium seems to isolate the storage of local and webstore extension state. I don't foresee any conflicts or security issues though. It also *might* facilitate sharing state with webstore installations via browser sign-in, but I'm doubtful. Unpacked extensions are designed for development use so I wouldn't be surprised if features like that aren't supported.
