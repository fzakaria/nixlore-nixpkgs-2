From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] libGL: use headers from glvnd
Date: Mon, 05 Apr 2021 14:45:34 +0000
Message-ID: <118479.c813431886@nixpkgs.nixlore.dev>
In-Reply-To: <118479@nixpkgs.nixlore.dev>
References: <118479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118479#issuecomment-813431886
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the libGL and mesa commits should also have a description that explains the rationale, impact, etc. 

Ok, I'll add a rationale to the commit messages.

> Depending on how long this takes to review we could also merge (some of) the other commits independently or split them into a separate PR.

I don't think there is any subset of this PR that can be reviewed more easily.  Both the mesa and libglvnd changes affect every package that depends on opengl.  The other commits just fix the resulting issues.

> this part is difficult to review as we don't know which packages this might break (without running a full nixpkgs-review).

I'm happy for suggestions on how to better test this PR.  Rebuilding almost all of nixpkgs locally is probably not feasible.

> but if mesa.dev provides additional (or even just slightly different headers, e.g. due to older versions - wich seems very likely) this could potentially cause a lot of breakages (and due to the version change alone).

I would not expect any issues here.  If you use the nonfree nvidia drivers, you also compile against different headers (i.e., compile against mesa and link against nvidia).  That seems to work well.

Also note that we link applications against libglvnd, not mesa.  Even if the mesa headers provided more functions, applications couldn't use them because they don't exist in the libglvnd library.

> A dedicated output (driversdev) for just xatracker.pc seems a bit strange to me.

This was the easiest way to untangle the dependencies.  The `xatracker.pc` file is the only one that contains references to both the dev output (because of the headers), and to the drivers output (because of the llvm dependency).

Would you prefer to move the `xa_*.h` and `d3dadapter/*` headers to the driversdev output as well?
