From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6: fix mkspecs files for qmake
Date: Tue, 07 Feb 2023 02:42:43 +0000
Message-ID: <214943.rc1098117623@nixpkgs.nixlore.dev>
In-Reply-To: <214943@nixpkgs.nixlore.dev>
References: <214943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214943#discussion_r1098117623
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/functions/broken-mkspecs-files-disable.sh b/pkgs/development/libraries/qt-6/functions/broken-mkspecs-files-disable.sh
> @@ -0,0 +1,53 @@
> [...]
> +      echo mkspecs_file=$mkspecs_file; echo funcname=$funcname
> +      echo variable=$variable; echo default_tool=$default_tool
> +      echo suffix=$suffix; echo prepare=$prepare; echo instloc=$instloc
> +      echo tool_file=$tool_file
> +    fi
> +    # fix: $$qmlplugindump -> qmlplugindump
> +    if [[ ${default_tool:0:2} == '$$' ]]
> +      then default_tool=${default_tool:2}; fi

There should be some bash magic to do the strip prefix things.
