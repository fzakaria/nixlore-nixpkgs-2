From: "sgillespie" <sgillespie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vulkan-tools-lunarg fails to install with assertion error from vulkan-headers
Date: Sun, 24 Apr 2022 18:52:50 +0000
Message-ID: <161060.c1107897102@nixpkgs.nixlore.dev>
In-Reply-To: <161060@nixpkgs.nixlore.dev>
References: <161060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161060#issuecomment-1107897102
X-GitHub-Login: sgillespie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't seem to build this with version 1.2.198.0:

```
/build/source/via/via_system_linux.cpp: In member function 'bool ViaSystemLinux::ReadDriverJson(std::string, bool&)':
/build/source/via/via_system_linux.cpp:577:23: error: 'int fclose(FILE*)' called on pointer returned from a mismatched allocation function [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wmismatched-dealloc-Werror=
mismatched-dealloc8;;]
  577 |                 fclose(fp);
      |                 ~~~~~~^~~~
```

EDIT: This has already been fixed here: https://github.com/LunarG/VulkanTools/issues/1615. The next version (1.3.204) should already have the fix.
