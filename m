From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg-full broken on Darwin (libglslang not found in configure step)
Date: Thu, 20 May 2021 08:27:03 +0000
Message-ID: <123758.c844856816@nixpkgs.nixlore.dev>
In-Reply-To: <123758@nixpkgs.nixlore.dev>
References: <123758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123758#issuecomment-844856816
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can just disable glslang on darwin. `libavfilter/glslang.cpp` is not a filter itself, but a utility library for vulkan filters. The `configure` script confirms this, listing glsl as a dependency of vulkan filters only. We already disable vulkan on darwin, so can disable this as well.
