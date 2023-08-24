From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: mesa on darwin
Date: Thu, 24 Aug 2023 23:36:39 +0000
Message-ID: <233265.c1692547513@nixpkgs.nixlore.dev>
In-Reply-To: <233265@nixpkgs.nixlore.dev>
References: <233265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233265#issuecomment-1692547513
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those packages don’t require Mesa. They support Darwin upstream and should be able to link against the system OpenGL.framework. I was able to build moderngl and pyglet but not screeninfo using the patch I linked in my previous reply. See below for details.

Note: Darwin was added to `meta.platforms` and removed from `meta.broken` as necessary.

* moderngl: Make libGLX conditional on platform. Add the ApplicationsServices framework to the `buildInputs` of glcontext (a dependency) and make libGLX conditional.
* pyglet: Modify `load_library` to be appropriate for Darwin.
* screeninfo: Requires Cython, but it won’t build once that’s added to `buildInputs` on Darwin because it also requires pyobjc-framework-Cocoa (see #101360 and #105156).
