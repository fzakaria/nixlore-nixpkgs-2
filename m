From: "ashuramaruzxc" <ashuramaruzxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AMD AMF(AMD Media Framework)
Date: Tue, 01 Apr 2025 10:48:41 +0000
Message-ID: <204502.c2768957890@nixpkgs.nixlore.dev>
In-Reply-To: <204502@nixpkgs.nixlore.dev>
References: <204502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204502#issuecomment-2768957890
X-GitHub-Login: ashuramaruzxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@koffydrop 
> EDIT:
After this I had issues running a game that worked fine before and after more digging, the VK_ICD_FILENAMES variable wasn't actually doing anything and the system was still using the amdvlk driver. After adding AMD_VULKAN_ICD = "RADV"; it now prefers mesa, but the encoders don't work with ffmpeg, I am more lost than before now.

amf requires to use another VK_ICD [example](https://wiki.archlinux.org/title/FFmpeg#AMD_AMF), which completely messes up mesa drivers, the only viable solution i see so far is to make something similar to `nixpkgs.config.cudaSupport` making it override some packages like obs or kdenlive with a proper VK_ICD. 
I don't have amd gpu anymore because of such issues but regardless we could try make a draft pr proposing this solution
