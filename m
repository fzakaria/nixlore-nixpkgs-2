From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pretalx: init at 2.3.2
Date: Sun, 14 May 2023 13:50:18 +0000
Message-ID: <231684.c1546905111@nixpkgs.nixlore.dev>
In-Reply-To: <231684@nixpkgs.nixlore.dev>
References: <231684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231684#issuecomment-1546905111
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Missing staticfiles manifest entry for 'common/img/favicon-32x32.png'

The files are present below the `STATIC_ROOT`, not yet sure what and where the manifest is.

```python
gunicorn[1220]: [2023-05-14 13:49:02 +0000] [1220] [ERROR] Error handling request /
gunicorn[1220]: Traceback (most recent call last):
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/core/handlers/exception.py", line 47, in inner
gunicorn[1220]:     response = get_response(request)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/core/handlers/base.py", line 204, in _get_response
gunicorn[1220]:     response = response.render()
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/template/response.py", line 105, in render
gunicorn[1220]:     self.content = self.rendered_content
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/template/response.py", line 83, in rendered_content
gunicorn[1220]:     return template.render(context, self._request)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/template/backends/django.py", line 61, in render
gunicorn[1220]:     return self.template.render(context)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/template/base.py", line 170, in render
gunicorn[1220]:     return self._render(context)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/template/base.py", line 162, in _render
gunicorn[1220]:     return self.nodelist.render(context)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/template/base.py", line 938, in render
gunicorn[1220]:     bit = node.render_annotated(context)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/template/base.py", line 905, in render_annotated
gunicorn[1220]:     return self.render(context)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/template/loader_tags.py", line 150, in render
gunicorn[1220]:     return compiled_parent._render(context)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/template/base.py", line 162, in _render
gunicorn[1220]:     return self.nodelist.render(context)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/template/base.py", line 938, in render
gunicorn[1220]:     bit = node.render_annotated(context)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/template/base.py", line 905, in render_annotated
gunicorn[1220]:     return self.render(context)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/template/defaulttags.py", line 315, in render
gunicorn[1220]:     return nodelist.render(context)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/template/base.py", line 938, in render
gunicorn[1220]:     bit = node.render_annotated(context)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/template/base.py", line 905, in render_annotated
gunicorn[1220]:     return self.render(context)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/templatetags/static.py", line 106, in render
gunicorn[1220]:     url = self.url(context)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/templatetags/static.py", line 103, in url
gunicorn[1220]:     return self.handle_simple(path)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/templatetags/static.py", line 118, in handle_simple
gunicorn[1220]:     return staticfiles_storage.url(path)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/contrib/staticfiles/storage.py", line 147, in url
gunicorn[1220]:     return self._url(self.stored_name, name, force)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/contrib/staticfiles/storage.py", line 126, in _url
gunicorn[1220]:     hashed_name = hashed_name_func(*args)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/contrib/staticfiles/storage.py", line 417, in stored_name
gunicorn[1220]:     raise ValueError("Missing staticfiles manifest entry for '%s'" % clean_name)
gunicorn[1220]: ValueError: Missing staticfiles manifest entry for 'common/img/favicon-32x32.png'
gunicorn[1220]: During handling of the above exception, another exception occurred:
gunicorn[1220]: Traceback (most recent call last):
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/core/handlers/exception.py", line 47, in inner
gunicorn[1220]:     response = get_response(request)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/utils/deprecation.py", line 117, in __call__
gunicorn[1220]:     response = response or self.get_response(request)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/core/handlers/exception.py", line 49, in inner
gunicorn[1220]:     response = response_for_exception(request, exc)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/core/handlers/exception.py", line 114, in response_for_exception
gunicorn[1220]:     response = handle_uncaught_exception(request, get_resolver(get_urlconf()), sys.exc_info())
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/core/handlers/exception.py", line 153, in handle_uncaught_exception
gunicorn[1220]:     return callback(request)
gunicorn[1220]:   File "/nix/store/2kkxgp6jvq7s49f1nqg0rbck3h09lbkv-pretalx-2.3.1-489/lib/python3.10/site-packages/pretalx/common/views.py", line 148, in handle_500
gunicorn[1220]:     return HttpResponseServerError(template.render(context))
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/template/backends/django.py", line 61, in render
gunicorn[1220]:     return self.template.render(context)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/template/base.py", line 170, in render
gunicorn[1220]:     return self._render(context)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/template/base.py", line 162, in _render
gunicorn[1220]:     return self.nodelist.render(context)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/template/base.py", line 938, in render
gunicorn[1220]:     bit = node.render_annotated(context)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/template/base.py", line 905, in render_annotated
gunicorn[1220]:     return self.render(context)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/template/loader_tags.py", line 150, in render
gunicorn[1220]:     return compiled_parent._render(context)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/template/base.py", line 162, in _render
gunicorn[1220]:     return self.nodelist.render(context)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/template/base.py", line 938, in render
gunicorn[1220]:     bit = node.render_annotated(context)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/template/base.py", line 905, in render_annotated
gunicorn[1220]:     return self.render(context)
gunicorn[1220]:   File "/nix/store/sbdzly5n4rlkflm012whgap5yyvg7zd6-python3.10-django-compressor-4.3.1/lib/python3.10/site-packages/compressor/templatetags/compress.py", line 160, in render
gunicorn[1220]:     return self.render_compressed(
gunicorn[1220]:   File "/nix/store/sbdzly5n4rlkflm012whgap5yyvg7zd6-python3.10-django-compressor-4.3.1/lib/python3.10/site-packages/compressor/templatetags/compress.py", line 106, in render_compressed
gunicorn[1220]:     return self.render_offline(context)
gunicorn[1220]:   File "/nix/store/sbdzly5n4rlkflm012whgap5yyvg7zd6-python3.10-django-compressor-4.3.1/lib/python3.10/site-packages/compressor/templatetags/compress.py", line 71, in render_offline
gunicorn[1220]:     original_content = self.get_original_content(context)
gunicorn[1220]:   File "/nix/store/sbdzly5n4rlkflm012whgap5yyvg7zd6-python3.10-django-compressor-4.3.1/lib/python3.10/site-packages/compressor/templatetags/compress.py", line 146, in get_original_content
gunicorn[1220]:     return self.nodelist.render(context)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/template/base.py", line 938, in render
gunicorn[1220]:     bit = node.render_annotated(context)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/template/base.py", line 905, in render_annotated
gunicorn[1220]:     return self.render(context)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/templatetags/static.py", line 106, in render
gunicorn[1220]:     url = self.url(context)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/templatetags/static.py", line 103, in url
gunicorn[1220]:     return self.handle_simple(path)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/templatetags/static.py", line 118, in handle_simple
gunicorn[1220]:     return staticfiles_storage.url(path)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/contrib/staticfiles/storage.py", line 147, in url
gunicorn[1220]:     return self._url(self.stored_name, name, force)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/contrib/staticfiles/storage.py", line 126, in _url
gunicorn[1220]:     hashed_name = hashed_name_func(*args)
gunicorn[1220]:   File "/nix/store/ycwynk2cl97p0md7aqz0cpnrvsm8wlqi-python3.10-django-3.2.19/lib/python3.10/site-packages/django/contrib/staticfiles/storage.py", line 417, in stored_name
gunicorn[1220]:     raise ValueError("Missing staticfiles manifest entry for '%s'" % clean_name)
gunicorn[1220]: ValueError: Missing staticfiles manifest entry for 'common/scss/error.scss'
[...]
