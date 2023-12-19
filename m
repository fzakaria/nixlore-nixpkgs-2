From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Long boot with devices with ":" in path
Date: Tue, 19 Dec 2023 21:16:30 +0000
Message-ID: <249836.c1863483771@nixpkgs.nixlore.dev>
In-Reply-To: <249836@nixpkgs.nixlore.dev>
References: <249836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249836#issuecomment-1863483771
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suggest that we change the `waitDevice` function to take an optional second argument, the file system type.  If that argument is set *and* it is set to "`bcachefs`" then (and only then) do we set `IFS`.

Of course, this only works if the auto-generated configs correctly set the file system type.  @Madouura Can you point me to the commit where you changed the auto-generation process?
