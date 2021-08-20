From: "babbaj" <babbaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam/fhsenv: reorder and fix VK_ICD_FILENAMES
Date: Fri, 20 Aug 2021 02:39:29 +0000
Message-ID: <126435.c902386418@nixpkgs.nixlore.dev>
In-Reply-To: <126435@nixpkgs.nixlore.dev>
References: <126435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126435#issuecomment-902386418
X-GitHub-Login: babbaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@critbase I just tested my system with an amd gpu and with the amdvlk driver added it does show up in /run/opengl-driver
```console
[babbaj@nixos:~]$ ls /run/opengl-driver/share/vulkan/icd.d/
amd_icd64.json         lvp_icd.x86_64.json
intel_icd.x86_64.json  radeon_icd.x86_64.json

[babbaj@nixos:~]$ cat /run/opengl-driver/share/vulkan/icd.d/amd_icd64.json 
{
  "file_format_version": "1.0.0",
  "ICD": {
    "library_path": "/nix/store/vq25p9l8ynlhjag6kzkacypivdwr8svr-amdvlk-2021.Q3.2/lib/amdvlk64.so",
    "api_version": "1.2.182"
  },
  "layer": {
    "name": "VK_LAYER_AMD_switchable_graphics_64",
    "type": "GLOBAL",
    "library_path": "/nix/store/vq25p9l8ynlhjag6kzkacypivdwr8svr-amdvlk-2021.Q3.2/lib/amdvlk64.so",
    "api_version": "1.2.182",
    "implementation_version": "1",
    "description": "AMD switchable graphics layer",
    "functions": {
      "vkGetInstanceProcAddr": "vk_icdGetInstanceProcAddrSG",
      "vkGetDeviceProcAddr": "vk_icdGetDeviceProcAddrSG"
    },
    "disable_environment": {
      "DISABLE_LAYER_AMD_SWITCHABLE_GRAPHICS_1": "1"
    }
  }
}
```

I think /run/opengl-driver might even be good enough to replace /usr/share/vulkan
