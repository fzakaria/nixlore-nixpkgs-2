From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpcs3: 0.0.19-12975-37383f421 -> 0.0.20-13222-8c2fd5095
Date: Wed, 02 Feb 2022 11:44:16 +0000
Message-ID: <156544.rc797522936@nixpkgs.nixlore.dev>
In-Reply-To: <156544.rc797450093@nixpkgs.nixlore.dev>
References: <156544@nixpkgs.nixlore.dev> <156544.rc797450093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156544#discussion_r797522936
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/rpcs3/default.nix b/pkgs/misc/emulators/rpcs3/default.nix
> @@ -8,30 +8,54 @@
> [...]
> -    #define RPCS3_GIT_VERSION "${gitVersion}"
> +    #define RPCS3_GIT_VERSION "${rpcs3GitVersion}"
>      #define RPCS3_GIT_FULL_BRANCH "RPCS3/rpcs3/master"
>      #define RPCS3_GIT_BRANCH "HEAD"
>      #define RPCS3_GIT_VERSION_NO_UPDATE 1
>      EOF
> +
> +    # Hack around LLVMs ittapi dodgyness

Patching it out would require modifying LLVM's build system, and I'm not really game to mess with that.

As far as hacks go, it's pretty clean. I'm just working around the fact that it can't `git clone` from a remote repo inside the build sandbox.

rpcs3 also uses a custom LLVM fork in a submodule, which makes it even more annoying.

This is the relevant CMake code:
```cmake
if(NOT DEFINED ITTAPI_GIT_REPOSITORY)
    set(ITTAPI_GIT_REPOSITORY https://github.com/intel/ittapi.git)
endif()

if(NOT DEFINED ITTAPI_GIT_TAG)
    set(ITTAPI_GIT_TAG v3.18.12)
endif()

if(NOT DEFINED ITTAPI_SOURCE_DIR)
    set(ITTAPI_SOURCE_DIR ${PROJECT_BINARY_DIR})
endif()

if(NOT EXISTS ${ITTAPI_SOURCE_DIR}/ittapi)
    execute_process(COMMAND ${GIT_EXECUTABLE} clone ${ITTAPI_GIT_REPOSITORY}
                    WORKING_DIRECTORY ${ITTAPI_SOURCE_DIR}
                    RESULT_VARIABLE GIT_CLONE_RESULT)
    if(NOT GIT_CLONE_RESULT EQUAL "0")
        message(FATAL_ERROR "git clone ${ITTAPI_GIT_REPOSITORY} failed with ${GIT_CLONE_RESULT}, please clone ${ITTAPI_GIT_REPOSITORY}")
    endif()
endif()

execute_process(COMMAND ${GIT_EXECUTABLE} checkout ${ITTAPI_GIT_TAG}
                WORKING_DIRECTORY ${ITTAPI_SOURCE_DIR}/ittapi
                RESULT_VARIABLE GIT_CHECKOUT_RESULT)
if(NOT GIT_CHECKOUT_RESULT EQUAL "0")
    message(FATAL_ERROR "git checkout ${ITTAPI_GIT_TAG} failed with ${GIT_CHECKOUT_RESULT}, please checkout ${ITTAPI_GIT_TAG} at ${ITTAPI_SOURCE_DIR}/ittapi")
endif()

include_directories( ${ITTAPI_SOURCE_DIR}/ittapi/include/ 
```
