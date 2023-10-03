From: "webframp" <webframp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: granted wrapper script throws return error
Date: Tue, 03 Oct 2023 21:45:19 +0000
Message-ID: <258867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258867
X-GitHub-Login: webframp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Installing latest unstable granted package throws this error:
```console
/nix/store/ql5y0fm75s4sdjlgmdwvq64c9q520iwi-granted-0.17.1/bin/.assume-wrapped: line 161: return: can only `return' from a function or sourced script
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. add granted from unstable pkgs
2. run `assume -c`
3. Error should be visible and `echo $?` should equal 2

### Expected behavior
Output should not include the error:
```console
? Please select the profile you would like to assume: profile-name 
[i] To assume this profile again later without needing to select it, run this command:
> assume profile-name -c
[i] use -s to open a specific service ( https://docs.commonfate.io/granted/usage/console )
[i] Opening a console for profile-name in your browser...
```
### Additional context
My dotfiles repo with usage is here, but not asking for someone to debug my specific setup:

* https://github.com/webframp/dotfiles/blob/main/hosts/galvatron-wsl/configuration.nix#L143

I used to maintain a naive version of a granted pkg in my personal files but am trying to use upstream packages where they exist. Happy to help test/contribute where needed for this package.

* https://github.com/webframp/dotfiles/blob/120ca81035dd4448ebb417c2e3bf4b0f41ec2db3/pkgs/granted/default.nix

.assume-wrapped script
```sh
#!/bin/sh

#GRANTED_FLAG - what assumego told the shell to do
#GRANTED_n - the data from assumego

# pass an environment variable to the Go binary if the Granted alias hasn't been configured
_this_type=$(type -- "${0##*/}" 2>&1)
# If the type command failed, this is probably a sourced
# file because $0 will be the login shell, e.g., -bash.
# In that case the output will typically contain 'not found'.
# In the case of zsh, the output will contain the word 'alias'.
# shellcheck disable=SC3028
if [ "${_this_type#*not found}" != "$_this_type" ] ||
    [ "${_this_type#*alias}" != "$_this_type" ] || 
    [ "${BASH_SOURCE:-$0}" != "${0}" ]; then
  GRANTED_RETURN_STATUS="true"
  export GRANTED_ALIAS_CONFIGURED="true"
fi

# in some cases such as github actions, the SHELL env var is not available to the program
# so here we set it explicitly
GRANTED_OUTPUT=$(assumego "$@")

GRANTED_STATUS=$?
# shellcheck disable=SC2162
IFS=' ' read GRANTED_FLAG GRANTED_1 GRANTED_2 GRANTED_3 GRANTED_4 GRANTED_5 GRANTED_6 GRANTED_7 GRANTED_8 GRANTED_9 GRANTED_10 GRANTED_11 << EOF
${GRANTED_OUTPUT}
EOF

# # unset the exported GRANTED_ALIAS_CONFIGURED flag
unset GRANTED_ALIAS_CONFIGURED

# remove carriage return
GRANTED_FLAG=$(printf '%s\n' "$GRANTED_FLAG" | tr -d '\r')

if [ "$GRANTED_FLAG" = "GrantedDesume" ]; then
  unset AWS_ACCESS_KEY_ID
  unset AWS_SECRET_ACCESS_KEY
  unset AWS_SESSION_TOKEN
  unset AWS_PROFILE
  unset AWS_REGION
  unset AWS_SESSION_EXPIRATION
  unset AWS_CREDENTIAL_EXPIRATION

  unset GRANTED_SSO
  unset GRANTED_SSO_START_URL
  unset GRANTED_SSO_ROLE_NAME
  unset GRANTED_SSO_REGION
  unset GRANTED_SSO_ACCOUNT_ID
fi


if [ "$GRANTED_FLAG" = "GrantedAssume" ]; then
  # unset any previous vars
  unset AWS_ACCESS_KEY_ID
  unset AWS_SECRET_ACCESS_KEY
  unset AWS_SESSION_TOKEN
  unset AWS_PROFILE
  unset AWS_REGION
  unset AWS_DEFAULT_REGION
  unset AWS_SESSION_EXPIRATION
  unset AWS_CREDENTIAL_EXPIRATION

  unset GRANTED_SSO
  unset GRANTED_SSO_START_URL
  unset GRANTED_SSO_ROLE_NAME
  unset GRANTED_SSO_REGION
  unset GRANTED_SSO_ACCOUNT_ID

  # shellcheck disable=SC2124
  export GRANTED_COMMAND="$@"

  export GRANTED_SSO="${GRANTED_7}"

  if [ ! "${GRANTED_1}" = "None" ]; then
    export AWS_ACCESS_KEY_ID="${GRANTED_1}"
  fi
  if [ ! "${GRANTED_2}" = "None" ]; then
    export AWS_SECRET_ACCESS_KEY="${GRANTED_2}"
  fi
  if [ ! "${GRANTED_3}" = "None" ]; then
    export AWS_SESSION_TOKEN="${GRANTED_3}"
  fi
  if [ ! "${GRANTED_4}" = "None" ]; then
    export AWS_PROFILE="${GRANTED_4}"
  fi
  if [ ! "${GRANTED_5}" = "None" ]; then
    export AWS_REGION="${GRANTED_5}"
    export AWS_DEFAULT_REGION="${GRANTED_5}"
  fi
  # The following are both variations of the same thing supported by the AWS CLI
  # AWS_SESSION_EXPIRATION
  # AWS_CREDENTIAL_EXPIRATION
  if [ ! "${GRANTED_6}" = "None" ]; then
    export AWS_SESSION_EXPIRATION="${GRANTED_6}"
    export AWS_CREDENTIAL_EXPIRATION="${GRANTED_6}"
  fi
  if [ ! "${GRANTED_7}" = "None" ]; then
    export GRANTED_SSO="${GRANTED_7}"
  fi
  if [ ! "${GRANTED_8}" = "None" ]; then
    export GRANTED_SSO_START_URL="${GRANTED_8}"
  fi
  if [ ! "${GRANTED_9}" = "None" ]; then
    export GRANTED_SSO_ROLE_NAME="${GRANTED_9}"
  fi
  if [ ! "${GRANTED_10}" = "None" ]; then
    export GRANTED_SSO_REGION="${GRANTED_10}"
  fi
  if [ ! "${GRANTED_11}" = "None" ]; then
    export GRANTED_SSO_ACCOUNT_ID="${GRANTED_11}"
  fi
fi

# Mark: Automatically re-assume when credentials expire.
_is_assume_expired() {
  [ -z "${AWS_PROFILE}" ] && return 1

  # Note: this must remain compatible with both BSD and GNU date.
  # TODO: This should probably run a few minutes (configurable) before it expires.
  # shellcheck disable=SC2034,SC3043 # Only used by zsh
  local curent_time expiry
  current_time="$(date -Iseconds)"
  expiry="$AWS_SESSION_EXPIRATION"
  # shellcheck disable=SC3010,SC3054 # Only used by zsh
  [[ "${current_time}" > "${expiry}" ]]
}

granted_auto_reassume() {
  # Nothing to do, we can't reassume a profile that we don't know.
  [ -z "${AWS_PROFILE}" ] && return 0

  _is_assume_expired || return 0

  [ "${GRANTED_QUIET:-}" = "true" ] ||
    printf 'granted session expired; reassuming %s\n.' "${AWS_PROFILE}" >&2
  assume "${AWS_PROFILE}"
}

if [ -n "${ZSH_NAME:-}" ] && [ "${GRANTED_ENABLE_AUTO_REASSUME:-}" = "true" ]; then
  # shellcheck disable=SC2154,SC3054
  pfuncs=$(print -l -- "${preexec_functions[*]}")
  if [ "${pfuncs#*granted_auto_reassume}" = "$pfuncs" ]
  then
    autoload -Uz add-zsh-hook
    add-zsh-hook preexec granted_auto_reassume
  fi
fi


# The GrantedOutput flag should be followed by a newline, then the output.
# This way, the shell script can omit the first line containing the flag and return the unaltered output to the stdout
# This is great as it works well with the -exec flag
if [ "$GRANTED_FLAG" = "GrantedOutput" ]; then
  printf '%s\n' "${GRANTED_OUTPUT}" | sed -n '1!p'
fi

if [ "$GRANTED_RETURN_STATUS" = "true" ]; then
  # We definitely want return here and not exit because we are operating within
  # a sourced file. Calling exit would exit the login shell.
  return $GRANTED_STATUS
fi

```
### Notify maintainers

@ivankovnatsky

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.90.1-microsoft-standard-WSL2, NixOS, 23.05 (Stoat), 23.05.20230930.32dcb45`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - nixpkgs: `/nix/store/anh1m8q5k4b32aic8fnlzlpy07yb0ydh-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258867
