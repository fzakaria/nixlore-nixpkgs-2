From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Tue, 16 Jan 2024 13:28:25 +0000
Message-ID: <190129.c1893743725@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#issuecomment-1893743725
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@raphaelr thanks for all the info.  I ended up being able to reproduce the same problem.

I got the same error reliably when I switched the patching target from:

`AfterTargets="Restore" BeforeTargets="Build"` to: `BeforeTargets="Build"`

I couldn't find a way to make a general target like this that worked across all the various projects that are built, so I decided to change approach and split the task into two:

`<Target Name="PatchIlasm" BeforeTargets="BuildIlFile" DependsOnTargets="ResolveIlToolPaths">`

`<Target Name="PatchCrossgen" BeforeTargets="_CreateR2RImages" DependsOnTargets="_PrepareForReadyToRunCompilation">`

I hope this is more reliable, because it's hooked directly to the targets that call the executables.

This latest version includes an upgrade script, and an upgrade to 8.0.1 which was done with it.  I rearranged how source is fetched, and how releases are defined, to assist with that.
