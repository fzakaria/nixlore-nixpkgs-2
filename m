From: "hiroqn" <hiroqn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitHub runner failing
Date: Fri, 25 Mar 2022 06:35:32 +0000
Message-ID: <158970.c1078704454@nixpkgs.nixlore.dev>
In-Reply-To: <158970@nixpkgs.nixlore.dev>
References: <158970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158970#issuecomment-1078704454
X-GitHub-Login: hiroqn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got same error, but runner works well.

Maybe, this code cause this issue
https://github.com/actions/runner/blob/408d6c579c36f0eb318acfdafdcbafc872696501/src/Misc/layoutroot/config.sh#L65
```bash
# Change directory to the script root directory
# https://stackoverflow.com/questions/59895/getting-the-source-directory-of-a-bash-script-from-within
SOURCE="${BASH_SOURCE[0]}"
while [ -h "$SOURCE" ]; do # resolve $SOURCE until the file is no longer a symlink
  DIR="$( cd -P "$( dirname "$SOURCE" )" && pwd )"
  SOURCE="$(readlink "$SOURCE")"
  [[ $SOURCE != /* ]] && SOURCE="$DIR/$SOURCE" # if $SOURCE was a relative symlink, we need to resolve it relative to the path where the symlink file was located
done
DIR="$( cd -P "$( dirname "$SOURCE" )" && pwd )"
cd "$DIR"

source ./env.sh
```
With my try, `source ./env.sh` this code is executed at `/nix/store` and get `Permission denied` error.

I don't know  where `source ./env.sh` should be executed at, `$RUNNER_ROOT` looks like correct place.

this is test code
```nix
{pkgs ? (import <nixpkgs> {}) }: 
 
 pkgs.writers.writeBash "test" '' 
SOURCE="''${BASH_SOURCE[0]}" 
echo $SOURCE 
while [ -h "$SOURCE" ]; do # resolve $SOURCE until the file is no longer a symlink 
  DIR="$( cd -P "$( dirname "$SOURCE" )" && pwd )" 
  SOURCE="$(readlink "$SOURCE")" 
  [[ $SOURCE != /* ]] && SOURCE="$DIR/$SOURCE" # if $SOURCE was a relative symlink, we need to resolve it relative to the path where the symlink file was located 
  echo $SOURCE 
done 
DIR="$( cd -P "$( dirname "$SOURCE" )" && pwd )" 
echo $DIR 
''
```
