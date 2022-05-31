From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nethermind: init at 1.13.1
Date: Tue, 31 May 2022 19:09:12 +0000
Message-ID: <175632.rc886035753@nixpkgs.nixlore.dev>
In-Reply-To: <175632.patch.2cf332bdc6ac@nixpkgs.nixlore.dev>
References: <175632@nixpkgs.nixlore.dev> <175632.patch.2cf332bdc6ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175632#discussion_r886035753
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/nethermind/remove-git-hash.patch b/pkgs/applications/blockchains/nethermind/remove-git-hash.patch
> @@ -0,0 +1,23 @@
> [...]
> +-  </Target>
> +-
> +-  <Target Name="StoreGitHashBeforePublish" BeforeTargets="BeforePublish">
> +-    <Message Text="---&gt; Generating Git Hash file Before Publish" Importance="High" />
> +-    <Exec Command="git describe --tags --long --always &gt; git-hash" />
> +-    <Copy SourceFiles="@(GitHash)" DestinationFiles="$(PublishDir)\git-hash" />
> +-  </Target>
> +-

This breaks because during build time, there's no git and it's not necessarily a git repo either.

Maybe there's a better way to work around this?
