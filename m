From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Wed, 17 Nov 2021 02:59:29 +0000
Message-ID: <119719.c971129241@nixpkgs.nixlore.dev>
In-Reply-To: <119719@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#issuecomment-971129241
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glad to see this got merged!
I just updated my server to the module in the master branch now and to the latest seafile and seahub versions. Seafile itself works just fine still, I can sync with my client. But seahub seems to have stopped working. I get a cryptic python error in the seahub log and the webui says the page is unavailable after I login.

This might just be something I'm doing wrong, but any ideas as to what could have caused this?

Seahub.log error
```
2021-11-17 00:44:25,983 [WARNING] django.request:222 log_response Not Found: /favicon.ico
2021-11-17 02:34:43,023 [ERROR] django.request:222 log_response Internal Server Error: /
Traceback (most recent call last):
  File "/nix/store/dsb4rxn2vh17d9z1hvp554rhd3ffx5vp-python3-3.9.6-env/lib/python3.9/site-packages/django/core/handlers/exception.py", line 34, in inner
    response = get_response(request)
  File "/nix/store/dsb4rxn2vh17d9z1hvp554rhd3ffx5vp-python3-3.9.6-env/lib/python3.9/site-packages/django/core/handlers/base.py", line 115, in _get_response
    response = self.process_exception_by_middleware(e, request)
  File "/nix/store/dsb4rxn2vh17d9z1hvp554rhd3ffx5vp-python3-3.9.6-env/lib/python3.9/site-packages/django/core/handlers/base.py", line 113, in _get_response
    response = wrapped_callback(request, *callback_args, **callback_kwargs)
  File "/nix/store/wknwv8s3dj7xc7v8jlfmyxazqjwbzpdg-python3.9-seahub-8.0.7/seahub/auth/decorators.py", line 27, in _wrapped_view
    return view_func(request, *args, **kwargs)
  File "/nix/store/wknwv8s3dj7xc7v8jlfmyxazqjwbzpdg-python3.9-seahub-8.0.7/seahub/views/__init__.py", line 1173, in react_fake_view
    return render(request, "react_app.html", {
  File "/nix/store/dsb4rxn2vh17d9z1hvp554rhd3ffx5vp-python3-3.9.6-env/lib/python3.9/site-packages/django/shortcuts.py", line 36, in render
    content = loader.render_to_string(template_name, context, request, using=using)
  File "/nix/store/dsb4rxn2vh17d9z1hvp554rhd3ffx5vp-python3-3.9.6-env/lib/python3.9/site-packages/django/template/loader.py", line 62, in render_to_string
    return template.render(context, request)
  File "/nix/store/dsb4rxn2vh17d9z1hvp554rhd3ffx5vp-python3-3.9.6-env/lib/python3.9/site-packages/django/template/backends/django.py", line 61, in render
    return self.template.render(context)
  File "/nix/store/dsb4rxn2vh17d9z1hvp554rhd3ffx5vp-python3-3.9.6-env/lib/python3.9/site-packages/django/template/base.py", line 171, in render
    return self._render(context)
  File "/nix/store/dsb4rxn2vh17d9z1hvp554rhd3ffx5vp-python3-3.9.6-env/lib/python3.9/site-packages/django/template/base.py", line 163, in _render
    return self.nodelist.render(context)
  File "/nix/store/dsb4rxn2vh17d9z1hvp554rhd3ffx5vp-python3-3.9.6-env/lib/python3.9/site-packages/django/template/base.py", line 937, in render
    bit = node.render_annotated(context)
  File "/nix/store/dsb4rxn2vh17d9z1hvp554rhd3ffx5vp-python3-3.9.6-env/lib/python3.9/site-packages/django/template/base.py", line 904, in render_annotated
    return self.render(context)
  File "/nix/store/dsb4rxn2vh17d9z1hvp554rhd3ffx5vp-python3-3.9.6-env/lib/python3.9/site-packages/django/template/loader_tags.py", line 150, in render
    return compiled_parent._render(context)
  File "/nix/store/dsb4rxn2vh17d9z1hvp554rhd3ffx5vp-python3-3.9.6-env/lib/python3.9/site-packages/django/template/base.py", line 163, in _render
    return self.nodelist.render(context)
  File "/nix/store/dsb4rxn2vh17d9z1hvp554rhd3ffx5vp-python3-3.9.6-env/lib/python3.9/site-packages/django/template/base.py", line 937, in render
    bit = node.render_annotated(context)
  File "/nix/store/dsb4rxn2vh17d9z1hvp554rhd3ffx5vp-python3-3.9.6-env/lib/python3.9/site-packages/django/template/base.py", line 904, in render_annotated
    return self.render(context)
  File "/nix/store/dsb4rxn2vh17d9z1hvp554rhd3ffx5vp-python3-3.9.6-env/lib/python3.9/site-packages/django/template/library.py", line 192, in render
    output = self.func(*resolved_args, **resolved_kwargs)
  File "/nix/store/dsb4rxn2vh17d9z1hvp554rhd3ffx5vp-python3-3.9.6-env/lib/python3.9/site-packages/webpack_loader/templatetags/webpack_loader.py", line 20, in render_bundle
    tags = utils.get_as_tags(
  File "/nix/store/dsb4rxn2vh17d9z1hvp554rhd3ffx5vp-python3-3.9.6-env/lib/python3.9/site-packages/webpack_loader/utils.py", line 61, in get_as_tags
    bundle = _get_bundle(bundle_name, extension, config)
  File "/nix/store/dsb4rxn2vh17d9z1hvp554rhd3ffx5vp-python3-3.9.6-env/lib/python3.9/site-packages/webpack_loader/utils.py", line 39, in _get_bundle
    bundle = get_loader(config).get_bundle(bundle_name)
  File "/nix/store/dsb4rxn2vh17d9z1hvp554rhd3ffx5vp-python3-3.9.6-env/lib/python3.9/site-packages/webpack_loader/loader.py", line 97, in get_bundle
    filtered_chunks = self.filter_chunks(chunks)
  File "/nix/store/dsb4rxn2vh17d9z1hvp554rhd3ffx5vp-python3-3.9.6-env/lib/python3.9/site-packages/webpack_loader/loader.py", line 45, in filter_chunks
    ignore = any(regex.match(chunk)
  File "/nix/store/dsb4rxn2vh17d9z1hvp554rhd3ffx5vp-python3-3.9.6-env/lib/python3.9/site-packages/webpack_loader/loader.py", line 45, in <genexpr>
    ignore = any(regex.match(chunk)
TypeError: expected string or bytes-like object
```
