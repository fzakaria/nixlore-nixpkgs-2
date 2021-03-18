From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldb: Switch from llvmPackages_latest to llvmPackages
Date: Thu, 18 Mar 2021 11:25:39 +0000
Message-ID: <116736.c801843148@nixpkgs.nixlore.dev>
In-Reply-To: <116736@nixpkgs.nixlore.dev>
References: <116736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116736#issuecomment-801843148
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some more context:
```
  clang = llvmPackages.clang;
  clang-manpages = llvmPackages.clang-manpages;
  lld = llvmPackages.lld;
  llvm = llvmPackages.llvm;
  llvm-manpages = llvmPackages.llvm-manpages;
```

But I just noticed the following is also somewhat inconsistent (though here it makes way more sense IMO):
```
  clang-tools = callPackage ../development/tools/clang-tools {
    llvmPackages = llvmPackages_latest;
  };

  clang-analyzer = callPackage ../development/tools/analysis/clang-analyzer {
    llvmPackages = llvmPackages_latest;
    inherit (llvmPackages_latest) clang;
  };
```

IMO all of the aliases (i.e. the attributes that reference `llvmPackages.XYZ` or `llvmPackages_latest.XYZ`) should point to the same version.
