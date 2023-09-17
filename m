From: "dbrgn" <dbrgn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Seafile: Cannot set background image
Date: Sun, 17 Sep 2023 13:52:28 +0000
Message-ID: <255686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255686
X-GitHub-Login: dbrgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I set up Seafile on NixOS, behind Nginx. Logging in works, but I cannot change the background image ("Read-only file system"):

```
2023-09-17 13:43:42,372 [ERROR] django.request:224 log_response Internal Server Error: /api/v2.1/admin/login-background-image/
Traceback (most recent call last):
  File "/nix/store/iwrmnsam0ykal6dg1930j46kvms2ik61-python3.10-django-3.2.20/lib/python3.10/site-packages/django/core/handlers/exception.py", line 47, in inner
    response = get_response(request)
  File "/nix/store/iwrmnsam0ykal6dg1930j46kvms2ik61-python3.10-django-3.2.20/lib/python3.10/site-packages/django/core/handlers/base.py", line 181, in _get_response
    response = wrapped_callback(request, *callback_args, **callback_kwargs)
  File "/nix/store/iwrmnsam0ykal6dg1930j46kvms2ik61-python3.10-django-3.2.20/lib/python3.10/site-packages/django/views/decorators/csrf.py", line 54, in wrapped_view
    return view_func(*args, **kwargs)
  File "/nix/store/iwrmnsam0ykal6dg1930j46kvms2ik61-python3.10-django-3.2.20/lib/python3.10/site-packages/django/views/generic/base.py", line 70, in view
    return self.dispatch(request, *args, **kwargs)
  File "/nix/store/pcad5bx38hfsmhcjah4gvcbir3nbzn3a-python3.10-djangorestframework-3.14.0/lib/python3.10/site-packages/rest_framework/views.py", line 509, in dispatch
    response = self.handle_exception(exc)
  File "/nix/store/pcad5bx38hfsmhcjah4gvcbir3nbzn3a-python3.10-djangorestframework-3.14.0/lib/python3.10/site-packages/rest_framework/views.py", line 469, in handle_exception
    self.raise_uncaught_exception(exc)
  File "/nix/store/pcad5bx38hfsmhcjah4gvcbir3nbzn3a-python3.10-djangorestframework-3.14.0/lib/python3.10/site-packages/rest_framework/views.py", line 480, in raise_uncaught_exception
    raise exc
  File "/nix/store/pcad5bx38hfsmhcjah4gvcbir3nbzn3a-python3.10-djangorestframework-3.14.0/lib/python3.10/site-packages/rest_framework/views.py", line 506, in dispatch
    response = handler(request, *args, **kwargs)
  File "/nix/store/3rmpp955gs5rwxrfv8cnwjpw97g6by62-seahub-9.0.10/seahub/api2/endpoints/admin/login_bg_image.py", line 42, in post
    os.makedirs(SEAHUB_DATA_ROOT)
  File "/nix/store/bc45k1n0pkrdkr3xa6w84w1xhkl1kkyp-python3-3.10.12/lib/python3.10/os.py", line 225, in makedirs
    mkdir(name, mode)
OSError: [Errno 30] Read-only file system: '/nix/store/3rmpp955gs5rwxrfv8cnwjpw97g6by62-seahub-9.0.10/seahub/../../../seahub-data'
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Go to /sys/web-settings/
2. Change "Login Background Image"

### Expected behavior

I should be able to set the login background image either through a file upload, or through a nix config variable.

### Notify maintainers

@greizgh @schmittlauch 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
# nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.42, NixOS, 23.05 (Stoat), 23.05.20230830.8418899`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `""`
 - nixpkgs: `not found`
```

(I guess nix-shell -p doesn't work because I'm using flakes.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255686
